Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50919606A33E
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NkeY4HWz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViNVa1N+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X0swD5JU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oAAVp4q0sNGqVOATPWhGRYjnvBMtHINs8H8cgDsbXbs=; b=NkeY4HWzxJyDFgQPxQBcmQ1unV
	XCuaq+uvoXBXZAe2C1aLsFwAaC0mr9o4O7QXWeDuQBlBNraS7l6hHYeP1BG+vghIETO45yllg5XzP
	D0coWCe0zyBpp/lkB1suxrULZa3y9GSTEPloLdLQB2R8p63IK8OAuljpQvuZGoP30HT7SYJlXCo/7
	m1aEElgqHej6jagD7XHTdkQreV8bWKvXbOxXBsSbanGI0af7Og606YyqOJ9+irTCbwlXZ+CbpfzN2
	LSY3qXY0Xh3/SM1TRRN+6DtR91Bc8GjosogP+W+UNZUnXZ+CYlAYO6iqp7+w8cnVCaP2+opRAhtt+
	+u15N1Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzk-00000008FRf-0F4N;
	Mon, 21 Dec 2026 14:04:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzf-00000008FPE-3AFu
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:04:05 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV4J23247615
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=; b=ViNVa1N+8XYidPOV
	9bbv81Sdwtpy32bQVFPcMQqpkn4Xv+QYBzsaREJGoMpNwIetxZbhnfo+ZGB+902r
	Eg/avnkMpSQ7vUX1t4/ZZTglaGWToH7h+ulWJoAo60w2gjTyU7+Eea09fm3eTjv1
	BPSMvrL8dr8latX1bYejIyJ7qDQbp8OKGfLuHnyClYJeb6iLQga/0Mt99Wj8WAmC
	Lxlg81LzALPjFazs4gmPKzb8Hi4wbMHYz1WCi+E++Yn+jTG2a0DjbeiTKMMvh/Ib
	/cfCkvnjdEtFGn3kNcLGC4CWngNwkUbDgOzmeXX0y4GLBrR3POJyRvv0ph+8RAPo
	jhojyQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:03 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd8852f043so1821093137.0
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861842; x=1798466642; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
        b=X0swD5JU7d4QmJknFN7PmiTHGRbtLV5+QzrxVri/PvV0+AVimJGGzecyvqJokWxFhV
         mAYRu9V3fsryrR2Yq5LTkOABPE28qfdSQLRa2wTanBq4qR7uE7eyCmerF94BoSwx5Z1Q
         HLM7QcIlYoJb1ZpxUTKmjxZ1q1J7ksRON6p33gDYTVeThjaFX71oc05i9YuPfiZBO49y
         hP9GrBn+BoHI43/oU7lbFDqf+AufDYTC5ua4GiAq2sGhiKWld2FKDp/S57XtlDZhWuND
         F7/LKaiFDHzEroN30xYYs5lYH8iWvWDYcwVmHMzJmnqW2O9UWmgZWrH4kKVD3jbdRjpH
         HX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861842; x=1798466642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgZPlkyiolIGq+Yvhau6ZMmS0f2xCt8D3UWmnUu2/eE=;
        b=gKy+rI9lm6Zzj3+M007wzxrgtuXTQAiBJcHs0boRcV7TbE57BANdYCnocDdQP47JN/
         DZAjKqWvhdn8z01qPa4P4P5rtX+8NEhlCXEIggaNxlppOZqtW0rm9jVmAdViqqabvnj5
         Ujbab2MdPA6mOSaS//xamh+cs3zm3EKZymng4dwoakvjkuViRqBLZFi1fq1N6+Ydh1E+
         AJbB0pbzmUGSVXTRlQ2x9pleUbj2ZOyZdvfC1QiQ7G+c3qA1biIq1vyU7K7X5X9SOohL
         Ct3bYa77R0LtSqdy5HyIpN1Jw57b2fVeXoIAuyXdxDuCuWCB1+VBadd1lervSdIP5oUZ
         479A==
X-Forwarded-Encrypted: i=1; AL+hErGFlKywvxvf81H+Kb7JSGgjIowrFSdbm6nffbx63/6Hkq7+4UiQHWvAGkncZKzsAUi5o2svgI2Bj0w=@lists.infradead.org
X-Gm-Message-State: AB4q+uFRzVn8qseEstoG9OYhgO74xvIfQ32JyIKHYuWbh/M4S8wVTlxs
	sezbLLScrNdfiDOQnCF4P2/FD+z399cl0dxpbOxF8o+ZIeV0u+xeK+dyTKhgLodHzVxyBpKYF+w
	iJWdrNKiiri6PUfq3AD1iL0BtDkrRibvUo8NHt/c8gHOVV1aP36VdlhP06XsDYh8UpkCM
X-Gm-Gg: AZFdTZdOZjK3j883dD3n1vTlMS+HTV5nqejV2KfaC1H6YMoz17MRBNqvyJRbWodywro
	H3rcr3slj9DCj60g3+iWJn7QrnszbSQU9vwwZJlVpJIki62t9PTJbu1I1m/hswbloO7IwQWbkuH
	9L79UTKhSoqdtmbIkrSo397ebPQEqZXgbxChmSUu7TUrheTEPBdUU2FlcIyMW0SlzI5VKKLAKEo
	QJ/kmh4EQCEJ7WfwG0jPg2PtB18gO2Dk/8id25ZWPsWv5Up+91R+7AXYUW50gk56MYirm/ueHJn
	xadHs1a9TLeBUGdupZcLZXGmucels/zHc1O8uzOmpoiKemhvy/OIRLb29me8UVgXJ3CFm+DcyUA
	I8utBdYmk6MQM7ySfChc64TqBmn8OF/IB2RAg9HkZaxl9hicTUFctod7T1JjzFImC4w4bJVabEU
	ZBT9pR0w==
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd908b9090mr2318139137.17.1797861842018;
        Mon, 21 Dec 2026 06:04:02 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd908b9090mr2318081137.17.1797861841482;
        Mon, 21 Dec 2026 06:04:01 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf86e05b8fsm1341269a12.0.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:28 +0100
Subject: [PATCH v3 3/9] drm/msm/dpu: Add INTF9-11 for Eliza SoC and other
 variants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-3-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2320;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wGzpA/84Q/Q+8C/WoPpwNjBcH/N48wd/Ejh1aA6DIRs=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG/f0YbuqvXOVnnKWg4/W2qSM0rzs+KuffNE
 3hHgeVJY4eJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvwAKCRDBN2bmhouD
 17J4D/0fY25WutYKoMpMJkSazlTb/FoemJsvyE/ChOBC+D2Pu+CFP9nuSLeYzCEKhOn4V1ZkliL
 gIVvJpXiWKZzc5yM87iG99wTAnhWL8IaS/P6S34hYfL5T83XbONbtSTP0bWAQqc9rtY7cYRCfda
 iZ4XP9tU7Pu7RCe+XbNlqNeNvwqJkpTf3WZngk+c2VCvIE5G0iVVHbPLhiB53ZHYFuV2EvUT3LK
 bJfROINEsfv+XO4IPvM5jI6s094beUlZVzolpuMLDVWBOCQdLvLOJHcBLFaSv5gJRnAb/Xd/zkc
 AHoE9uxggpbBwP2no1gniVJZa7vECTnicvwzolsmvofaP5pGt2VFYAks5SNlpNDHoiJXl5j8vee
 0wiY6hUku1NWKgoQo7bKO6RdyXUCMPryptr0mqHeIE/k5Kd6HE58H0h31WHkBxIoNx/odi9Antb
 hVSTcZpVSESZ/EVO8F3WXyJZsFx3RET2s3Dn/6w4l7ikB9BdMFFrAfTUB0VG2+Qb9xec1UwyNF8
 3jy8srlOR/QLJtc/O1i6zsqWUCY4Y3D5qbUHG78FtLLqKb3mWFf0xVcDvRDkBqLYqA4b4qNcaNO
 0+zd0Ru58S294eu/I5HMqPPDVEC6RwpdUycBtoUDE3JLXFMK9Ftgy/uVbaOfqa/5MNpyWlvuwHl
 7ogOdBzXaHdLQ1A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: Tt-UAGXF8uCYMFhEWVEjh8smNCJLE8P1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXygpqCemPX5H9
 zkyReNqk9th7Rtc3ULqnjfVz8mysYkGoDFudZGzy8P6cByaAQN2A2DJObVKRvZTmN8zhgBszCTj
 rUQV45WXOJt/lFZ9/7Xsz5+jhdHsWdk=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931d3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=NQTCnAHhZfjL7tFg0p8A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: Tt-UAGXF8uCYMFhEWVEjh8smNCJLE8P1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3yye8mCmoH++
 h78l09XsakaeQ/WPohYBtZtArUZpiGfeaqfeQsjW7q2h+ut+JZ3sVNTylguqWx21x/nxZZMIYtJ
 2mvTsVePgI0Q2XBG+01YDg4ux1Fu1tIzShf6Bzq9NaxJnuJD2iYVyAuUhpuzR7Dw0dkCEPYPg99
 bxaS1ljiIM//znc37/ZJTeRUT3UEu2neGqMWND7SdbaGvHHUhIQoHyFlMdYekpTIv8XpQSQf3Pr
 GJhoaKzdHESdm0cvw0tUigKxtVDtZVrTfIpDP0JV07r4ScsJ0iIo2x81IhTj1TowrVnu7CWNRTx
 13vaVXLpGJXw+ngDieIlcngM9yffev/xTGnK2tRfrGfoEDFjW+hAGs2L2nrw7LS9mEnjgj0jb0t
 PDO9WBm6fI3LcNDI1dcYSp0Rb9Zv27Q8OqPh2zakNfWcqi1Bu303EaW8uRDBbTx7UtVW4lMQLH0
 0vYA6urEE9xf+4zTcow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060404_224575_1BFC3D59 
X-CRM114-Status: GOOD (  12.66  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eliza SoC has INTF9-11 interrupts, Nord SoC 9 and 10.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v3:
1. Split patch. This was part of my v1 of HDMI set, sent first time in
   August 2026.

https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 15 +++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..f6d1f944f4ba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
+	[MDP_INTF11_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
+		MDP_INTF_REV_7xxx_INTR_EN(11),
+		MDP_INTF_REV_7xxx_INTR_STATUS(11)
+	},
 };
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..231809607be1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,9 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
+	MDP_INTF11_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..bdcc0caa4e4f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,9 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
+	INTF_11,
 	INTF_MAX
 };
 

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
