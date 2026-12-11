Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C560606A329
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGPuS54g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BOdzNqnp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pg1unkiM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZgiCUeJHPGi5b8A2VDgcPt9sxK1QyRWrMRweg/ks98I=; b=BGPuS54gfDlj//hVAecWPzJu4/
	Fuevlg1MU5n4SzwNu2WO4855mkNnXA9C/I83vcgUN4/zCb0QC5QVTPeUb1HsePXQA3GM4Ss5nJgJ9
	SAYXlJKwggIKxvCPL6GBy16opVFxgG9iFjXJnWB+9QhVVvTvTPdEIhPEQAT1lvK4HrJaOx3zW+1ST
	hPvq4KlCsUWw6YcYpB/RhtnOaXfTW+n+lGQaOrml7bb3Y/CXZ9uN4pbH90Ir/yJtZ+MAvsDDivInm
	YDFcp6YVmWvyCMKJpiEvFaArMpzph6RycaDbSt5HpoOhgmoEh/5If8QI1ATJLtRoTfJS589dKjeRD
	cRfcGm2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGO-00000000Uqo-27GO;
	Fri, 11 Dec 2026 10:54:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGK-00000000Uq8-23D1
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:54:07 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6EZ1473706
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LYn26pSQcAX2GZlcJnbE+r
	fBfcltQFZjgEFfTnGGk4U=; b=BOdzNqnp0PQgxnvyZHEv50WiN2fzagc1/wLO7q
	S3V6wUpoUJFm0YIv1Evma55b8cnb+x824y31KR4a9Rcr+o/S6ZWVR/y4WHHy3b0F
	AjA96eU+ebRal8THfxD9qTVM04CQPehR4d9RgfqSHkz+QR27x+5oY3fe/E0lEEH+
	QSe7jPv2lNy9I7LDtEiQpBAvSKNlWJ/cpvFrurV8jpCn1WD29vy7S6P2v/o0k5ml
	S5pppo5FCyhD5z/P6HbdHWR23OQbNM7GkkgEmEQFGp0FxJMUPlfbqe/ACNQZgGT6
	aW7hhbMqhu9vumhMvUVzjOEtx4YSS2mK0H0OV4nfJ1nG5U1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0xv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so8638145ad.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986443; x=1797591243; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=Pg1unkiMTm5tSIjI/g7BerkoAuKqEAWJ7yxrlLCsmjN942XmNrGmAUG5nPQRW/TAYy
         ztCA4loU8T/rdWc1rlvpf17VrPKa8O2gx9iOOuLDPkuTYhDys4zNHh4fx8DhqlnEMLQ7
         QJAnT+OdUo9G4r7JU3w2/pnjLJb+QFHmc+aFtpyJGHFmpl9+m+k1b1GDJwZX/4ZiErsF
         x1sMcvpGHim6eL0KCowtk5ARVfiGnwAkXvHJhnyum5fN7ccsEIQm6EZYOsMSNBXJgA48
         g82+7tC77mhB5hK/IiahZW3fCw9Vn3tUwxdPlwfd9MaPfcSygMubBsZaMzK0xk0+iGhm
         oNuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986443; x=1797591243;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYn26pSQcAX2GZlcJnbE+rfBfcltQFZjgEFfTnGGk4U=;
        b=YG/Rbv8pPmlZvmz4LhBO3O2AKaNFxfSfR/sHwpscRvmbRtwnAqL3E8cbJCfpUV9Per
         VZmAUHKnUiImZUiL5DTkRzF38KTS5FQLeWXoWBd54RWa4vm6I0LqaEJW9NrO8pqjtMo0
         oSMjgcZOvwuf854n8l/BaMsWdW49tKIT+A+wn2GWBv635xhmimnbci1wVcBODwTWVkm3
         DIEdT/DbLrFaGVZMiVJK7/KjyQY5CPer3bGzuHZ+gEWJPJakuki+Bk3iikr4KasuDVoa
         gVkyDFDEv0QCikZyl/vZOophjUJzkZydGlxxDsws3b/DEDozgjjQT/+7hpc2o5tp/7ra
         AfFw==
X-Forwarded-Encrypted: i=1; AL+hErGG4Xm/gJtFYV0USBkqp0DFBjp2mbunNMZUI3EdbhUkhDzU130jCSHxTlvfbVmueFNjBMsl1kI2hRA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHK6Kt/bWsWXAotmxzappyJK1oJmAitCqwG7DacOGODe8HN8GID
	WeUOPuN4i4BOFIzyexD0vhmdDyLxzbuLrOusDij9XwTtj/Ek3NL1ixy3T9HoEX35n0RowfqXv7W
	JrVBFNFu84IHwDQaJBp6apHahbnRDJq+1sfh2yi5kh7ON8YVViyrh4FFBbnzoF9MmiMhj
X-Gm-Gg: AZFdTZe5isLryhT+jcx07JO9vZ79xL8bOlV7LpZULEq4veobZ0vMd8UtWtoiY3t1yaM
	yoGd9ri2mR5qlkOnIbq/auDADhcONaf9rjNZa0G+FAIX9PIanfDlopIW8axvdCLvJyy7fib/6MI
	QMHJGwWa5yJ2x5FvD/5VodGGBfXDsKO+aELr4Cs6LwCDaDO5fJktAqUpUPDXQNNnrkOSi3DFU0o
	3+KgVFV31TUXKLMGcAWhUZneMAUCHsZCYTtDElFkLBdscZVwhk1pSvST+2jzL+SN65oyo7w4ZLf
	nB5OEwoqFFCLMFGjQEUEVAMvylxH5Fsy6PvnzupwkJKEfTMZ+KrTnr3IABbKOKzMHK2qIRbznpg
	4GAEicF/91r6CbgpZKI39uN19knpakF1d+ccC68EzrIbsJYW7AGvpHS0KL62nj0Fs7i1dbyXXso
	k=
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746901a91.33.1796986442797;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ba83878bmr1746889a91.33.1796986442318;
        Fri, 11 Dec 2026 02:54:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:01 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v5 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 11 Dec 2026 16:23:44 +0530
Message-Id: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADnWG2sC/3XOy2oDMQwF0F8JXtfBkucRd9X/KF34IScOzbi1J
 6YlzL/XTiFhINkILkhH98IypUCZvW4uLFEJOcSphv5lw+xBT3viwdXMUOAgFACfYnLcpcLdzJ1
 QBsHLUZNi9eIrkQ8/V+394z/nszmSnRvRNg4hzzH9Xt8VaHuP5QJccMLeilFaD2Z4izlvv8/60
 8bTaVsHaw8K3ggQgGsCK6FRG6W96juHTwh5JwCGNSFbC+mk8YLQduoJ0d0JFHJNdK3FTimHUns
 x6gfEsix/6mVCJYgBAAA=
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=5394;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=+QkJOgKD3F5a3sWWOd2JpQ3Gm8YfqWEdYFf1ymVMjuA=;
 b=Gn9BC1FDZPz/JTQGJsM07A9NC7yPTlWptMBWExW/3ODcqsDeWl/XJGGM2VmEeibT2Sjr8ROxF
 e3ShYaMwmItB67sSby8Ce6YohSrj248KVdkjl+WYzhiTQJXR20iAlQk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9F5R8oGj3DJj
 +bsF1tFVoqBLCelX2yB0e9RTn9ufoKBAyTX6ksEOJ8xhVhO/btCna018CigOZnhlb1jpyiSN+PR
 Js51q8gdQ9aoh5TZxZ7oxHMiyE04rLs=
X-Proofpoint-ORIG-GUID: n7AHaafXNmG3C2SvQ7aLdjMPOMLe7uFg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX3I76q0I9/hGX
 38/kOVc1l53zwPg3srlxWG+8djVzMob1p6xOXQvOvRYfyJwatgGw5hO4q5Ui2GDnfuCmiXTYCt9
 +MWlgL3hCr3EB4sBqLL0U4Njvhn1ln0uG8VLmhKTVQpbdJn3ctAou/zTrY/zf+IaI0CJpjVaLlN
 X7adWzy7lLsAhLhmLjCaH2PABGczOSHWBaWwIrWPdcPhI3+Sd8PLNuFSUIzHVyCZ+91XJW8CIJo
 BCsD6wT+Cp0Mb9gOhk0DShVaI53AYXJuKbibSgTporhmjTFGmz7XUJ0Bd7dBkbw0EwwRGQ2Lxy/
 CCxFmPhYIjLgfi//Wz5Asq9Dk498ffVi4ubrcYZcnP32N5boFZWGpldIbMjPjC77f5Bv7ZoaMZc
 nkTY2hgqt3A++s9fIyytGaBgdNjFm7AIh9YS4uWQqF3ITzD90b9ohP8HhmwyJwtAlOAmNZzt40s
 sKGK2SJU+BGWeSwhO2w==
X-Proofpoint-GUID: n7AHaafXNmG3C2SvQ7aLdjMPOMLe7uFg
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd64b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025405_048109_A2FC4201 
X-CRM114-Status: GOOD (  17.34  )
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

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v5:
- Addressed and fixed all the sashiko comments. 
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration. 
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as 
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry) 
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1. 
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 386 ++++++++++++++-
 14 files changed, 1352 insertions(+), 21 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
