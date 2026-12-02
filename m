Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79469606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4CkxECjb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPk7wzl8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqwVWUzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=huF4zA1gMqivjAevABXFWI4JIap4GQswFeBTj2sDsvU=; b=4CkxECjbrAxkQk7KEZRGlqNuM4
	OayBie6plMR2SNN6UnGbpsk2aRW2WSQ0yedJE05Zi145jkmFPan9eElLNL0d2JumSykpixkCOgeji
	6C7kiG9LJRFUwgsA6Wdl7mhznd0SfP4lXnH3iNseFmUMJCE/Q+KmfzF1/phhmz2ZtyqejjIaEGeyG
	PNEnIDcqRHTk3Q/Mc+U3QuU0V4gFPWwKKRoWKFhIIFPQW/ZgeStbM8q3B0/T7OFcRiHlY/0JCQ95/
	mCJbp+KQeuiDKWP+SoW27IU2kIc7mX4k1ZTSIyF/JWyhAdsof//m9mndHrkceNMBuHGFkCroekRPx
	poNdyy2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh9l-0000000AzTJ-0x8j;
	Wed, 02 Dec 2026 10:01:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh9g-0000000AzRs-3OcO
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:01:43 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26os53267539
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=; b=mPk7wzl8lVL9iQbc
	xZs3Ud2/j15jAKpe3kanE0gIVqxCn4UskilsODVVyScm49n64Y4xl7ftFI41lMKp
	R8B4cd+4apMKpVZSEl1ktByJnH3Zc33bqVphfPuc1AC1wMIZheGHr6FFy0VWyBWn
	tyoasu4uymHD0mCYtoPgzPEYQDepO4D0CKCshRlBeSwr4Pb9nzfaYhlxTjO3xayt
	ZNMFrL2X4R9e3iHA69XAp0jhTJ6QleKfQH6o53Rmsnk3wprgwBjjmw7jeYm7B30F
	CgTeQf8ATdgKadBayMVICHP9sMX93gdzCrNb/SZeZrg4s+4ldK8GqfB9KFEuI+2d
	V0qJKQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3cnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:01:39 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso1891305241.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205698; x=1796810498; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=iqwVWUzdR8gJhQt9YN+RVz548/32Eha9If04DU/ZxBSLxCjyBzpJ8iYO8zWnrysfuh
         BnVxuh8IwCarfXHGZWiQLngaEAnWvLmTbz1vQpO6qXB67EdiwDjOfA6mG/7rhvAIndbe
         K0W7A6WJ5Ow7nip/GViRdO5kBnbDJwqbPXjlRTWqLDwEabO8OAAeRFX7ft2tId9VjtbM
         Kvfll0sTMzWLQDUAoxJUiwEE0iJvlIR1r4wrbBku/zf1rMKmshwjEAcTzDv2rdcxwslb
         BBDRnc+VsHGNq6BdJfRiA+qLYWjEs1IcNrcGxcmwN9mbuqyCR2/eaIM6at71Fo1IkTDF
         pGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205698; x=1796810498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=lveBM9WKugCDGeTAq6DhgwILnJh8mObXQ1zTDX5pqfZv1ZkpzJKWT7T3zfaNAwXTnI
         +Y031VYxt9od4H3nqARzifd/yYNterCEjJDbhr1wtFGerRcbOZefxKgzqdrgvva09aTa
         lhgaTLtmHKmz8GbJWRPi6X24+OoPbGwk0uuUAmWuKvkYyjv3K+9yV+rwc6WtD45vQqvd
         PGentFuYB9stKesjm+Kpm2wNIFy+45banIZfAPI2+FjWojATFsKpei4mbIWmTKrbdyZp
         9sit05rnC3soTtMvgR/diyFfcTA2B+pFlZ+wz3e7fd6j0dUOFqg0mIFuaRvVKACE1lWN
         TpOg==
X-Gm-Message-State: APuU4Z+BhhiBlOOAV9ziuJybGOvdE9IB+ogCWspx+RZXE5psWfdaOUP1
	SKJX9iO0lFhk9ij/zlx8l8byFr7ims58ofoplRA4io2YgpkEj8P1vhsBbLgOOCZUvIxBx1t0TRl
	ss0sCoQJYZwiDKibZNTax+RvEG6FUhAqoBtCquBCQO1gyjNSxKBWQK6HA1gf+h2PbzPY5
X-Gm-Gg: AZFdTZfkPkc7BNr3825RuwBSDsvz3ujfnCuOoV2Hnw+TRrgWssZMO++c08rxiRFZ7ff
	yFpDGzssB9NeUGopyD5hhesUQNp6dRr2uVjZ0hlk5NJnnCw4K+5rDx2D7moMLh6+rjN7Qo4YIzR
	tKQsnS72LkJpPn2TnAaAIad+c6qO3bwulphX2iXHi57XhZohAexPPtqC+p59FMC+rIKaGHsbhIu
	lSYj2n5oxiPNWqSWtr3PxALYuqslQ8BUKP1mcO2FBdRSpDbk6iWrbW0IdTOhCAedVdyvZltoXk6
	ZsX+DZ9tYv1Et0FHUEWqJmyY76+viGTQmhVoP+XBZY9FU8COrceL5u2QuyZTcC5+vj3CRwaYYlG
	J97MkobVtqNfkMI6Ule0TQHEuiLLkUKo7guHM4HobxlAIido6hScEC6hGoH8vso5AGF7TuvoABa
	BdbaOGlI9KYOlbXEXcjP+JPIapGnkV5YQK4Fck3NZaiA==
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574829137.22.1796205697968;
        Wed, 02 Dec 2026 02:01:37 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574769137.22.1796205697378;
        Wed, 02 Dec 2026 02:01:37 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:36 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:44 +0800
Subject: [PATCH v8 12/23] media: qcom: camss: Add Eliza compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-12-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=8352;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=/NdQ7X7Ii6feJQtAAcw9FIMGo6nOr1z03obXoWr/hHo=;
 b=QQ6ShbTSWbWI7zxh2y5JjUJQEtIY+OfFJYdCbAaWWEUTsnz942aXAyGbd4zGKMo6ELSCqu4C3
 UuCYC68lOmuDnnY2GhVmIPjMxzrjXTdxJPSwAFg+ovn7fguEzFdNakQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1WFWuRHP5Aq1
 ezsXNwAZ5XsteAXhHIuVrLqPdQA/CHGaSQbaXaqZVHZxXy4lHNZvEX8Srg9t9CNMoWISK8UkbPe
 8iZqgb60YsCPdmlhSf/YYx5+Ftc2wFk=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fec83 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=CMqixMJTW82Dl3Y2v78A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: _vPZ21arjS8Vt51fluSp6bfBgjk3wWhn
X-Proofpoint-ORIG-GUID: _vPZ21arjS8Vt51fluSp6bfBgjk3wWhn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxL0kcKReY2PI
 kqpS4FN3O4ovuyI7TJ6Hq9+sf1b41Y3SI+sl7LCAeWZCmK3sPcKW4nmaDQFLW5+vF2Hbv9U1SrN
 qaFc7TRaNg5aKHwsSAkz0GqRsk2f2/6NhmEpmIb7z3I1UA26ajtAMeHaXq2ZXhE7xtoQZTpqcyH
 0uXCfvpCagz4PgFlsrjDQ9rlh+Rl+/+g0qXWuqjtu6246NvH0aI3STTgf3hNAQAPsUl7SgDlAuN
 ylWD/XsjYJuMM6mbpoK89lZuaFEAM19CqxNmqZBZxW6IdqGpEKQ3fYpxct4rWE/VTO1y0LZ1CBo
 VuMAu4jPSIKw41JVV1Ccmh9q73Rj1lsycdvGv1DXZWKymbfQFMJyZ9NTbHoRq6cxBq0Ad9F94mQ
 3KB79Vnjk3hBI3CopnLwDdmTkK/S5A7gmxvkHUB/imkrNle2CCL7TkykJ3TlxaQYYWUTPgFqI4Z
 XvErrH76Q3oEvylNZhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020140_868498_8A580C23 
X-CRM114-Status: GOOD (  19.07  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CAMSS_ELIZA enum, Eliza compatible and Eliza CAMSS driver private
data. Eliza has 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPG
instances. CSIPHY resources are not listed because the PHYs are probed
standalone.

Eliza's CSID 970 and VFE 970 are register compatible with the SM8750
CSID 980 and VFE 980, so reuse the CSID 980 and VFE 980 hardware ops,
and the SM8750 interconnect and TPG resources. The differences are:

- the VFE RDI write master client IDs start at 20 instead of 23;
- the CSID, VFE and CAMNOC clock rates follow the Eliza camera clock
  controller frequency plan, so add Eliza specific CSID and VFE
  resource tables.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-980.c |   8 +-
 drivers/media/platform/qcom/camss/camss-vfe.c     |   1 +
 drivers/media/platform/qcom/camss/camss.c         | 167 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h         |   1 +
 4 files changed, 176 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
index 47f6c18190acfbf3c6ab49186fc73fde6a0ac799..a490e1f18f45a03f436e66fb6d5918dacafb3191 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-980.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
@@ -83,8 +83,14 @@
  * RDI3			3
  * GAMMA		4
  * STATES_BE		5
+ *
+ * On Eliza (VFE 970) the RDI write master client IDs start at 20.
  */
-#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define IS_VFE_970(vfe)	((vfe)->camss->res->version == CAMSS_ELIZA)
+
+#define RDI_WM_970(n)	((vfe_is_lite(vfe) ? 0x0 : 0x14) + (n))
+#define RDI_WM_980(n)	((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define RDI_WM(n)	(IS_VFE_970(vfe) ? RDI_WM_970(n) : RDI_WM_980(n))
 
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 0a199f75134998ebd7fc051644fac422c603fc79..ac7ab0e534e2086cd08fdfb020e0d12fbdb90b83 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -2049,6 +2049,7 @@ static int vfe_bpl_align_rdi(struct vfe_device *vfe)
 	case CAMSS_8650:
 	case CAMSS_8750:
 	case CAMSS_8775P:
+	case CAMSS_ELIZA:
 	case CAMSS_KAANAPALI:
 	case CAMSS_X1E80100:
 	case CAMSS_X1P42100:
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 92793863fac09cb6b402da4b5aaa7fe7062ec439..da7898ddc4b987c80b17b8c439d61b8b4a4ad2cd 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4731,6 +4731,157 @@ static const struct resources_icc icc_res_sm8750[] = {
 	},
 };
 
+static const struct camss_subdev_resources csid_res_eliza[] = {
+	/* CSID0 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid0" },
+		.interrupt = { "csid0" },
+		.csid = {
+			.id = 0,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID1 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid1" },
+		.interrupt = { "csid1" },
+		.csid = {
+			.id = 1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID2 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid2" },
+		.interrupt = { "csid2" },
+		.csid = {
+			.id = 2,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID_LITE0 */
+	{
+		.clock = { "vfe_lite_csid", "vfe_lite_cphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid_lite0" },
+		.interrupt = { "csid_lite0" },
+		.csid = {
+			.id = 3,
+			.is_lite = true,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	}
+};
+
+static const struct camss_subdev_resources vfe_res_eliza[] = {
+	/* VFE0 - TFE Full */
+	{
+		.clock = { "vfe0_fast_ahb", "vfe0",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe0" },
+		.interrupt = { "vfe0" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife0",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE1 - TFE Full */
+	{
+		.clock = { "vfe1_fast_ahb", "vfe1",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe1" },
+		.interrupt = { "vfe1" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife1",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE2 - TFE Full */
+	{
+		.clock = { "vfe2_fast_ahb", "vfe2",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe2" },
+		.interrupt = { "vfe2" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife2",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE3 - IFE Lite */
+	{
+		.clock = { "vfe_lite_ahb", "vfe_lite", "cpas_vfe_lite",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 400000000, 480000000 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe_lite0" },
+		.interrupt = { "vfe_lite0" },
+		.vfe = {
+			.line_num = 3,
+			.is_lite = true,
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	}
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6369,6 +6520,21 @@ static void camss_remove(struct platform_device *pdev)
 	camss_genpd_cleanup(camss);
 }
 
+static const struct camss_resources eliza_resources = {
+	.version = CAMSS_ELIZA,
+	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
+	.csid_res = csid_res_eliza,
+	.vfe_res = vfe_res_eliza,
+	.icc_res = icc_res_sm8750,
+	.tpg_res = tpg_res_8775p,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 4,
+	.tpg_num = 2,
+	.csid_num = ARRAY_SIZE(csid_res_eliza),
+	.vfe_num = ARRAY_SIZE(vfe_res_eliza),
+};
+
 static const struct camss_resources kaanapali_resources = {
 	.version = CAMSS_KAANAPALI,
 	.pd_name = "top",
@@ -6653,6 +6819,7 @@ static const struct camss_resources x1p42100_resources = {
 };
 
 static const struct of_device_id camss_dt_match[] = {
+	{ .compatible = "qcom,eliza-camss", .data = &eliza_resources },
 	{ .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
 	{ .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
 	{ .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 18ff09834f57092d9fa7498aaa16ae154ae99e94..f6f613274ba5b1b6647896eba32ea5442f4cecc7 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -98,6 +98,7 @@ enum camss_version {
 	CAMSS_8650,
 	CAMSS_8750,
 	CAMSS_8775P,
+	CAMSS_ELIZA,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,
 	CAMSS_X1P42100,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
